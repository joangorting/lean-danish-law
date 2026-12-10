import DkLaw.Basic

namespace DkLaw.D.B20210237005
open DkLaw

def law : Law :=
  ⟨"B20210237005", "/eli/lta/2021/2370", "BEKH",
   "Bekendtgørelse om krydsoverensstemmelse for kalenderåret 2022", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 7, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 4, stk. 1", "4", 4⟩, ⟨"§ 4, stk. 1", "4", 5⟩, ⟨"§ 4, stk. 1", "4", 6⟩, ⟨"§ 4, stk. 1", "4", 7⟩, ⟨"§ 4, stk. 3", "69", 0⟩, ⟨"§ 4, stk. 5", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 3", "§ 69", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210237005
