import DkLaw.Basic

namespace DkLaw.D.B20200166305
open DkLaw

def law : Law :=
  ⟨"B20200166305", "/eli/lta/2020/1663", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om særlige restriktioner for dagtilbud, skoler, institutioner m.v. i visse kommuner i forbindelse med håndtering af covid-19", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200166305
