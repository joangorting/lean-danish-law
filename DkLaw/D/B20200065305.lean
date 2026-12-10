import DkLaw.Basic

namespace DkLaw.D.B20200065305
open DkLaw

def law : Law :=
  ⟨"B20200065305", "/eli/lta/2020/653", "BEKH",
   "Bekendtgørelse om klassificering og fastsættelse af mål for naturtilstanden i internationale naturbeskyttelsesområder", "Målbekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 3, stk. 1", "6", 0⟩, ⟨"§ 3, stk. 4", "4", 4⟩, ⟨"§ 3, stk. 5", "4", 4⟩, ⟨"§ 4, stk. 4", "5", 0⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 2", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200065305
