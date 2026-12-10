import DkLaw.Basic

namespace DkLaw.D.B20110019305
open DkLaw

def law : Law :=
  ⟨"B20110019305", "/eli/lta/2011/193", "BEKH",
   "Bekendtgørelse om indberetning af oplysninger til lægemiddelstatistik", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110019305
