import DkLaw.Basic

namespace DkLaw.D.A20130120429
open DkLaw

def law : Law :=
  ⟨"A20130120429", "/eli/lta/2013/1204", "LBKH",
   "Bekendtgørelse af lov om fremgangsmåden ved anmeldelse m.v. af visse oplysninger hos Erhvervsstyrelsen", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "1 a" ⟨"active", 4, []⟩ .leaf) "1 b" ⟨"active", 2, []⟩ (.node .leaf "1 c" ⟨"active", 2, []⟩ .leaf)) "10" ⟨"active", 3, []⟩ (.node (.node .leaf "11" ⟨"active", 1, []⟩ .leaf) "12" ⟨"repealed", 0, []⟩ (.node .leaf "13" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"repealed", 0, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 7, stk. 2", "3", 2⟩, ⟨"§ 10, stk. 1", "2", 0⟩, ⟨"§ 13, stk. 3", "2", 0⟩, ⟨"§ 13, stk. 3", "7", 0⟩, ⟨"§ 13, stk. 3", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20130120429
