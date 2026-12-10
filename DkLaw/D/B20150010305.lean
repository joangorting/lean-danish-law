import DkLaw.Basic

namespace DkLaw.D.B20150010305
open DkLaw

def law : Law :=
  ⟨"B20150010305", "/eli/lta/2015/103", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om kontrol med tilbagetagelse af fisk fra markedet med henblik på finansiel udligning eller fast støtte mv. (PO-bekendtgørelsen)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150010305
