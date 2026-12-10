import DkLaw.Basic

namespace DkLaw.D.B20190106503
open DkLaw

def law : Law :=
  ⟨"B20190106503", "/eli/lta/2019/1065", "ANDH",
   "Anordning om udmøntning af erindringsmønt i anledning af Hendes Majestæt Dronningens 80-års fødselsdag", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190106503
