import DkLaw.Basic

namespace DkLaw.D.B19270019903
open DkLaw

def law : Law :=
  ⟨"B19270019903", "/eli/lta/1927/199", "ANDH",
   "Anordning angaaende Indsendelse til Statsadvokaterne af Sager, som ikke findes egnede til Tiltale eller Forundersøgelse.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19270019903
