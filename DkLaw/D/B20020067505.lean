import DkLaw.Basic

namespace DkLaw.D.B20020067505
open DkLaw

def law : Law :=
  ⟨"B20020067505", "/eli/lta/2002/675", "BEKH",
   "Bekendtgørelse om ophævelse af Forordning angaaende visse Fartøiers Ahming og disses Æftersyn i Kjøbenhavn", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020067505
