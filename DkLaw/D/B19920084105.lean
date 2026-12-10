import DkLaw.Basic

namespace DkLaw.D.B19920084105
open DkLaw

def law : Law :=
  ⟨"B19920084105", "/eli/lta/1992/841", "BEKH",
   "Bekendtgørelse om autorisation af ritualer for dåb, nadver i hjemmet, skriftemål, vielse (bryllup), kirkelig velsignelse af borgerligt indgået ægteskab, jordpåkastelse og kirkeindvielseEfter Kirkemini", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920084105
