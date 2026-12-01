{{\#title Generate Custom LCD Characters for HD44780 Displays}}

= LCD Custom Character Generator (5x8 Grid)
<lcd-custom-character-generator-5x8-grid>
Select the grids to create a symbol or character. As you select the
grid, the corresponding bits in the byte array will be updated.

#block[
```
<div class="grid-wrapper">
    <div class="grid" id="grid"></div>
</div>
<div class="output" id="output">
    <h4 class="text-left">Generated Array</h4>
    <code id="rust-code"></code>
    <div class="button-wrapper">
        <button id="copy-btn">Copy</button>
    </div>
</div>
```

]
#block[
```
<button id="clear-btn">Clear</button>
<button id="invert-btn">Invert</button>
```

]
