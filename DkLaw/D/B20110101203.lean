import DkLaw.Basic

namespace DkLaw.D.B20110101203
open DkLaw

def law : Law :=
  ⟨"B20110101203", "/eli/lta/2011/1012", "ANDH",
   "Anordning om udmøntning af erindringsmønter i anledning af Hendes Majestæt Dronningens 40-års-regeringsjubilæum", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110101203
