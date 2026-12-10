import DkLaw.Basic

namespace DkLaw.D.B20110004905
open DkLaw

def law : Law :=
  ⟨"B20110004905", "/eli/lta/2011/49", "BEKH",
   "Bekendtgørelse for Færøerne om lande og territorier, hvor der anses at være en særlig risiko for hvidvask eller finansiering af terrorisme (FATF-listen)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110004905
