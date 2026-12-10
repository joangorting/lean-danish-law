import DkLaw.Basic

namespace DkLaw.D.A20200037429
open DkLaw

def law : Law :=
  ⟨"A20200037429", "/eli/lta/2020/374", "LBKH",
   "Bekendtgørelse af lov om afgift af bidraget til Arbejdsmarkedets Erhvervssikring og af arbejdsulykkeserstatninger m.v.", "Arbejdsskadeafgiftsloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"repealed", 0, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "8", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 5, stk. 3", "4", 0⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "1", 0⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 5", "8", 2⟩, ⟨"§ 8, stk. 5", "8", 3⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 11, stk. 1", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20200037429
