import DkLaw.Basic

namespace DkLaw.D.B20210040905
open DkLaw

def law : Law :=
  ⟨"B20210040905", "/eli/lta/2021/409", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om lukning og genåbning samt særlige restriktioner for skoler og institutioner m.v. i visse kommuner i forbindelse med håndtering af covid-19", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210040905
