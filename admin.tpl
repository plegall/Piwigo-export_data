{html_style}
.export-data-container {
  display: flex;
  flex-direction: column;
  padding: 0 30px;
  margin-top: 20px;
}

.export-data-intro {
  text-align: left;
  margin: 0 0 25px 0;
  opacity: 0.8;
}

.export-data-intro .icon-info-circled-1 {
  margin-right: 4px;
}

.export-data-header,
.export-data-line {
  display: flex;
  flex-direction: row;
  align-items: center;
  text-align: left;
}

.export-data-header div {
  font-size: 1.1em;
  font-weight: bold;
  color: #9e9e9e;
  padding-bottom: 5px;
  margin-bottom: 10px;
}

.export-data-line {
  height: auto !important;
  min-height: 56px;
  padding: 6px 0;
  box-sizing: border-box;
}

.export-data-type {
  width: 190px;
  min-width: 190px;
  padding-left: 15px;
  display: flex;
  align-items: center;
}

.export-data-header .export-data-type {
  padding-left: 15px;
}

.export-data-type-icon {
  display: inline-flex;
  justify-content: center;
  align-items: center;
  width: 30px;
  height: 30px;
  min-width: 30px;
  border-radius: 50%;
  margin-right: 12px;
  font-size: 15px;
}

.export-data-type-icon::before {
  margin: 0;
}

.export-data-type-label {
  font-weight: bold;
  font-size: 1.1em;
}

.export-data-count {
  width: 100px;
  min-width: 100px;
}

.export-data-line .export-data-count span {
  display: inline-block;
  min-width: 24px;
  max-width: none;
  padding: 3px 10px;
  font-weight: bold;
}

.export-data-description {
  flex-grow: 1;
  padding-right: 20px;
  line-height: 1.4;
}

.export-data-actions {
  display: flex;
  flex-direction: row;
  justify-content: flex-end;
  width: 190px;
  min-width: 190px;
  padding-right: 15px;
}

.export-data-actions a.head-button-2 {
  margin: 0 0 0 10px;
  padding: 7px 12px;
  align-items: center;
  color: inherit;
  text-decoration: none;
}

.export-data-actions a.head-button-2:hover {
  color: #ff7700 !important;
}

.export-data-actions a.head-button-2 i {
  margin-right: 4px;
}
{/html_style}

<div class="export-data-container">
  <p class="export-data-intro">
    <span class="icon-info-circled-1"></span>{'Each export is downloaded as a UTF-8 file. CSV files use a comma as separator and open in any spreadsheet software, JSON files are meant for developers and data migrations.'|translate}
  </p>

  <div class="export-data-header">
    <div class="export-data-type">{'Data'|translate}</div>
    <div class="export-data-count">{'Items'|translate}</div>
    <div class="export-data-description">{'Exported fields'|translate}</div>
    <div class="export-data-actions">{'Download'|translate}</div>
  </div>

{foreach from=$export_types key=type item=export_type}
  <div class="line export-data-line" id="export-data-{$type}">
    <div class="export-data-type">
      <span class="export-data-type-icon {$export_type.icon} {$export_type.color}"></span>
      <span class="export-data-type-label">{$export_type.label}</span>
    </div>

    <div class="export-data-count">
{if isset($export_type.count)}
      <span class="detail-item">{$export_type.count}</span>
{/if}
    </div>

    <div class="export-data-description">{$export_type.description}</div>

    <div class="export-data-actions">
      <a class="head-button-2" href="{$export_type.url_csv}" title="{'Download'|translate} CSV"><i class="icon-download"></i><p>CSV</p></a>
      <a class="head-button-2" href="{$export_type.url_json}" title="{'Download'|translate} JSON"><i class="icon-download"></i><p>JSON</p></a>
    </div>
  </div>
{/foreach}
</div>
