import DkLaw.Basic

namespace DkLaw.D.A20050002629
open DkLaw

def law : Law :=
  ⟨"A20050002629", "/eli/lta/2005/26", "LBKH",
   "Bekendtgørelse af lov om boligsparekontrakter", "Boligsparekontraktloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"repealed", 0, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"repealed", 0, []⟩ .leaf) "7" ⟨"repealed", 0, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 3", "1", 0⟩, ⟨"§ 11, stk. 1", "2", 0⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 2", "3", 0⟩, ⟨"§ 11, stk. 2", "1", 0⟩, ⟨"§ 11, stk. 2", "5", 0⟩, ⟨"§ 11, stk. 2", "7", 0⟩, ⟨"§ 11, stk. 2", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11, stk. 2", "§ 7", "repealed_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20050002629
