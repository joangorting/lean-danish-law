import DkLaw.Basic

namespace DkLaw.D.B20140125603
open DkLaw

def law : Law :=
  ⟨"B20140125603", "/eli/lta/2014/1256", "ANDH",
   "Anordning om udmøntning af erindringsmønter i anledning af Hendes Majestæt Dronningens 75-års-fødselsdag", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140125603
