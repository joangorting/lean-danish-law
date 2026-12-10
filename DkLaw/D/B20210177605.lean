import DkLaw.Basic

namespace DkLaw.D.B20210177605
open DkLaw

def law : Law :=
  ⟨"B20210177605", "/eli/lta/2021/1776", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indberetning af oplysninger vedrørende forsyning af medicinsk udstyr, personlige værnemidler og desinfektionsmidler i forbindelse med håndtering af cov", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210177605
