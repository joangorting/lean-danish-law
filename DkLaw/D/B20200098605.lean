import DkLaw.Basic

namespace DkLaw.D.B20200098605
open DkLaw

def law : Law :=
  ⟨"B20200098605", "/eli/lta/2020/986", "BEKH",
   "Bekendtgørelse om delegation af social- og indenrigsministerens beføjelser efter akt nr. 179 af 20. maj 2020 om kompensation for løn og faste omkostninger til foreninger, selvejende institutioner og f", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200098605
