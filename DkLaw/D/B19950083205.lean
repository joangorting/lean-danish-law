import DkLaw.Basic

namespace DkLaw.D.B19950083205
open DkLaw

def law : Law :=
  ⟨"B19950083205", "/eli/lta/1995/832", "BEKH",
   "Bekendtgørelse om strafforfølgning ved det internationale tribunal til pådømmelse af folkedrab og andre alvorlige overtrædelser af international humanitær ret begået i Rwanda m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19950083205
