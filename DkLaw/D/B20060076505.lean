import DkLaw.Basic

namespace DkLaw.D.B20060076505
open DkLaw

def law : Law :=
  ⟨"B20060076505", "/eli/lta/2006/765", "BEKH",
   "Bekendtgørelse om undervisningskompetence i Grønlands gymnasiale Uddannelse (GU) mv. (Pædagogikumbekendtgørelsen for Grønland)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060076505
