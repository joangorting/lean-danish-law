import DkLaw.Basic

namespace DkLaw.D.B20210169203
open DkLaw

def law : Law :=
  ⟨"B20210169203", "/eli/lta/2021/1692", "ANDH",
   "Anordning om udmøntning af erindringsmønt i anledning af Hendes Majestæt Dronningens 50-års Regeringsjubilæum", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210169203
