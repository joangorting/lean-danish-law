import DkLaw.Basic

namespace DkLaw.D.B20170956005
open DkLaw

def law : Law :=
  ⟨"B20170956005", "/eli/retsinfo/2017/9560", "BEKH",
   "BL 9-4 A Bestemmelser om ændring af Bestemmelser om luftfart med ubemandede luftfartøjer, som ikke vejer over 25 kg, BL 9-4, 3. udgave af 9. januar 2004 Udgave 1, 14. juni 2017", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170956005
