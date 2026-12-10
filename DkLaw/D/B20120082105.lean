import DkLaw.Basic

namespace DkLaw.D.B20120082105
open DkLaw

def law : Law :=
  ⟨"B20120082105", "/eli/lta/2012/821", "BEKH",
   "Bekendtgørelse om Sundhedsstyrelsens opgaver i forbindelse med forskellige ansøgningsprocedurer, samarbejdsprocedurerne om lægemiddelovervågning og procedurerne for voldgiftssager", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120082105
