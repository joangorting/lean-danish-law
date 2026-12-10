import DkLaw.Basic

namespace DkLaw.D.B19130018805
open DkLaw

def law : Law :=
  ⟨"B19130018805", "/eli/lta/1913/188", "BEKH",
   "Bekendtgørelse angående allerhøjeste Anerkendelse af 'Svenska Gustafsførsamlingen i København' og af Pastor Widner som dennes Præst", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19130018805
