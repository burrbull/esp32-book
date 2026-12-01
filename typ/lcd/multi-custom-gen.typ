{{\#title Multi Custom Character Generator for LCD1602 Displays}}

= Multi Custom Character Generator
<multi-custom-character-generator>
This is used when you want to combine multiple grids to create a symbol.
You can utilize adjacent grids on the 16x2 LCD display to design a
custom symbol or character. You can view the example symbol created with
this generator and how to use in Rust in the next page.

#block[
```
<div class="button-wrapper">
    <button id="clear-btn">Clear</button>
    <button id="invert-btn">Invert</button>
    <select id="grid-size">
        <option value="2">2 Grids</option>
        <option value="4">4 Grids</option>
        <option value="6">6 Grids</option>
        <option value="8">8 Grids</option>
    </select>
    <select id="grid-layout">
        <option value="single-row">Single Row</option>
        <option value="single-column">Single Column</option>
    </select>
</div>
<div class="grid-wrapper" id="grid-wrapper"></div>
<div class="output" id="output">
    <h4 class="text-left">Generated Array</h4>
    <code id="rust-code"></code>
    <div class="button-wrapper">
        <button id="copy-btn">Copy</button>
    </div>
</div>
```

]
