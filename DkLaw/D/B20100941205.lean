import DkLaw.Basic

namespace DkLaw.D.B20100941205
open DkLaw

def law : Law :=
  ⟨"B20100941205", "/eli/retsinfo/2010/9412", "BEKH",
   "Bestemmelser om ændring af BL 3-9, 3. udgave af 4. juli 1995, Bestemmelser om brand- og redningstjeneste – Udgave 1, 8. juli 2010", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100941205
