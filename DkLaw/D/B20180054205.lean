import DkLaw.Basic

namespace DkLaw.D.B20180054205
open DkLaw

def law : Law :=
  ⟨"B20180054205", "/eli/lta/2018/542", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod indførsel, fremstilling og overdragelse af lightere, der ikke er børnesikrede eller som kan henføres under begrebet novelty lighters", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180054205
