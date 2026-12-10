import DkLaw.Basic

namespace DkLaw.D.A18760015730
open DkLaw

def law : Law :=
  ⟨"A18760015730", "/eli/lta/1876/157", "LOVH",
   "Lov om Opfiskning af Ankere, Ankertouge, og andet Skibsredskab m.m. (* 1).", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A18760015730
