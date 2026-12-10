import DkLaw.Basic

namespace DkLaw.D.B20210178005
open DkLaw

def law : Law :=
  ⟨"B20210178005", "/eli/lta/2021/1780", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om midlertidig fravigelse af byggeloven som led i håndtering af COVID-19, for så vidt angår faciliteter til test og vaccination", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210178005
