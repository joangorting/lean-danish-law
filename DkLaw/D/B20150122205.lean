import DkLaw.Basic

namespace DkLaw.D.B20150122205
open DkLaw

def law : Law :=
  ⟨"B20150122205", "/eli/lta/2015/1222", "BEKH",
   "Bekendtgørelse om stillingsstruktur for videnskabeligt personale med forskningsopgaver ved arkiver, biblioteker, museer mv. under Kulturministeriet", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150122205
