/**
 * FIN-KNACK ADVISORS LLP – website enquiries → Google Sheets
 *
 * One-time setup (about 5 minutes):
 *   1. Create a new Google Sheet, e.g. "FIN-KNACK Website Enquiries".
 *   2. In the Sheet: Extensions → Apps Script. Delete what is there and paste this whole file.
 *   3. (Optional) Put the email that should get an alert for every enquiry in NOTIFY_EMAIL below.
 *   4. Click Save, choose the function "setup" in the toolbar, click Run, and allow access.
 *      This formats the sheet: header row, column widths, status dropdown and colours.
 *   5. Click Deploy → New deployment → gear icon → Web app.
 *        Execute as: Me      Who has access: Anyone
 *      Click Deploy and copy the "Web app URL" (it ends in /exec).
 *   6. Send that URL to Claude, or paste it into formEndpoint in the website's index.html.
 */

const SHEET_NAME = 'Enquiries';
const NOTIFY_EMAIL = '';   // e.g. 'yourname@gmail.com' – leave empty for no email alerts

const HEADERS = ['Received (IST)', 'Reference', 'Request type', 'Name', 'Email', 'Phone',
                 'Service required', 'Message', 'Status', 'Follow-up notes', 'Source'];
const STATUSES = ['New', 'Contacted', 'Proposal sent', 'Converted', 'Closed'];
const STATUS_COLOURS = { 'New': '#FFF1CC', 'Contacted': '#E2ECFF', 'Proposal sent': '#EDE5FF', 'Converted': '#D9F4EC', 'Closed': '#E8E8EE' };
const COL_STATUS = 9;

function setup() {
  const ss = SpreadsheetApp.getActiveSpreadsheet();
  ss.setSpreadsheetTimeZone('Asia/Kolkata');
  const sh = ss.getSheetByName(SHEET_NAME) || ss.insertSheet(SHEET_NAME, 0);

  sh.getRange(1, 1, 1, HEADERS.length).setValues([HEADERS])
    .setFontWeight('bold').setFontColor('#FFFFFF').setBackground('#141B5A')
    .setVerticalAlignment('middle').setHorizontalAlignment('left');
  sh.setFrozenRows(1);
  sh.setRowHeight(1, 36);
  [165, 150, 130, 170, 220, 140, 230, 420, 130, 260, 150].forEach((w, i) => sh.setColumnWidth(i + 1, w));

  const body = sh.getRange(2, 1, sh.getMaxRows() - 1, HEADERS.length);
  body.setVerticalAlignment('top');
  sh.getRange(2, 8, sh.getMaxRows() - 1, 1).setWrap(true);
  sh.getRange(2, 10, sh.getMaxRows() - 1, 1).setWrap(true);
  sh.getRange(2, 1, sh.getMaxRows() - 1, 1).setNumberFormat('dd-mmm-yyyy hh:mm am/pm');
  sh.getRange(2, 6, sh.getMaxRows() - 1, 1).setNumberFormat('@');

  const statusRange = sh.getRange(2, COL_STATUS, sh.getMaxRows() - 1, 1);
  statusRange.setDataValidation(SpreadsheetApp.newDataValidation().requireValueInList(STATUSES, true).setAllowInvalid(false).build());
  sh.setConditionalFormatRules(Object.keys(STATUS_COLOURS).map(k =>
    SpreadsheetApp.newConditionalFormatRule().whenTextEqualTo(k).setBackground(STATUS_COLOURS[k]).setBold(k === 'New').setRanges([statusRange]).build()));

  sh.getBandings().forEach(b => b.remove());
  body.applyRowBanding(SpreadsheetApp.BandingTheme.LIGHT_GREY, false, false);
  if (!sh.getFilter()) sh.getRange(1, 1, sh.getMaxRows(), HEADERS.length).createFilter();

  const blank = ss.getSheetByName('Sheet1');
  if (blank && blank.getLastRow() === 0 && ss.getSheets().length > 1) ss.deleteSheet(blank);
}

function doPost(e) {
  const lock = LockService.getScriptLock();
  lock.tryLock(10000);
  try {
    let d = {};
    try { d = JSON.parse(e.postData.contents); } catch (err) { d = (e && e.parameter) || {}; }
    if (d.website) return json_({ ok: true });            // hidden spam-trap field was filled: ignore bots

    const ss = SpreadsheetApp.getActiveSpreadsheet();
    let sh = ss.getSheetByName(SHEET_NAME);
    if (!sh) { setup(); sh = ss.getSheetByName(SHEET_NAME); }

    const clean = v => String(v == null ? '' : v).trim().replace(/^[=+\-@]/, "'$&").slice(0, 3000);
    const row = [new Date(), d.reference, d.type, d.name, d.email, d.phone, d.service, d.query, 'New', '', d.page]
      .map((v, i) => i === 0 ? v : clean(v));
    sh.appendRow(row);
    const r = sh.getLastRow();
    sh.getRange(r, COL_STATUS).setDataValidation(
      SpreadsheetApp.newDataValidation().requireValueInList(STATUSES, true).setAllowInvalid(false).build());

    if (NOTIFY_EMAIL) {
      try {
        MailApp.sendEmail({
          to: NOTIFY_EMAIL,
          subject: `New ${d.type || 'enquiry'} ${d.reference || ''} – ${d.name || ''}`,
          body: ['Name: ' + (d.name || ''), 'Phone: ' + (d.phone || ''), 'Email: ' + (d.email || ''),
                 'Service: ' + (d.service || ''), '', (d.query || ''), '', 'Open the sheet: ' + ss.getUrl()].join('\n'),
          replyTo: /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(d.email || '') ? d.email : undefined
        });
      } catch (mailErr) { /* the row is saved even if the alert email fails */ }
    }
    return json_({ ok: true, reference: d.reference || '' });
  } catch (err) {
    return json_({ ok: false, error: String(err) });
  } finally {
    lock.releaseLock();
  }
}

function doGet() { return json_({ ok: true, service: 'FIN-KNACK website enquiries' }); }

function json_(o) { return ContentService.createTextOutput(JSON.stringify(o)).setMimeType(ContentService.MimeType.JSON); }
