import DkLaw.Basic

namespace DkLaw.D.B20040084405
open DkLaw

def law : Law :=
  ⟨"B20040084405", "/eli/lta/2004/844", "BEKH",
   "Bekendtgørelse for Færøerne om strafforfølgning ved det internationale tribunal til pådømmelse af folkedrab og andre alvorlige overtrædelser af international humanitær ret begået i Rwanda m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040084405
