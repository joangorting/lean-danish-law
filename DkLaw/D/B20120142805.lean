import DkLaw.Basic

namespace DkLaw.D.B20120142805
open DkLaw

def law : Law :=
  ⟨"B20120142805", "/eli/lta/2012/1428", "BEKH",
   "Bekendtgørelse om Grønlands inddeling i retskredse", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120142805
