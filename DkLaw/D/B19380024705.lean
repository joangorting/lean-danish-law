import DkLaw.Basic

namespace DkLaw.D.B19380024705
open DkLaw

def law : Law :=
  ⟨"B19380024705", "/eli/lta/1938/247", "BEKH",
   "Bekendtgørelse angaaende Udtørring af Bygninger og Udryddelse af Husbukke m.m. ved Indblæsning af varm Luft fra transportable Anlæg.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19380024705
