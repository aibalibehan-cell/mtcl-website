(function(){
  var c = window._x9d;
  if(!c) return;
  var l = 0;
  for(var i=0; i<c.length; i++){ l += c[i].length; }
  var b = new Uint8Array(l);
  var o = 0;
  for(var i=0; i<c.length; i++){
    b.set(c[i], o);
    o += c[i].length;
  }
  var d = new TextDecoder('utf-8');
  var h = d.decode(b);
  document.open();
  document.write(h);
  document.close();
})();
