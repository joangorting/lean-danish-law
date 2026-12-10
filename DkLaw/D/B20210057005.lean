import DkLaw.Basic

namespace DkLaw.D.B20210057005
open DkLaw

def law : Law :=
  ⟨"B20210057005", "/eli/lta/2021/570", "BEKH",
   "Bekendtgørelse om forbud mod synlig anbringelse og fremvisning m.v. af tobaksvarer, tobakssurrogater og urtebaserede rygeprodukter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 7, []⟩ (.node .leaf "4" ⟨"active", 9, []⟩ .leaf)) "5" ⟨"active", 6, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 3, stk. 6", "3", 3⟩, ⟨"§ 3, stk. 7", "3", 3⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 1", "2", 2⟩, ⟨"§ 4, stk. 1", "2", 3⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 4, stk. 6", "4", 3⟩, ⟨"§ 4, stk. 8", "4", 1⟩, ⟨"§ 4, stk. 9", "4", 1⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 1", "2", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "2", 1⟩, ⟨"§ 5, stk. 3", "2", 2⟩, ⟨"§ 5, stk. 3", "3", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "4", 0⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210057005
