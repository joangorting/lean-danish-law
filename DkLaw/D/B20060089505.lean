import DkLaw.Basic

namespace DkLaw.D.B20060089505
open DkLaw

def law : Law :=
  ⟨"B20060089505", "/eli/lta/2006/895", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indførsel af hundehvalpe og kattekillinger fra europæiske lande, bekendtgørelse af instruks om sundhedseftersyn ved indførsel af levende husdyr, vejled", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060089505
