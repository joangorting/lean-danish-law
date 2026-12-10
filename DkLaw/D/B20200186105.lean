import DkLaw.Basic

namespace DkLaw.D.B20200186105
open DkLaw

def law : Law :=
  ⟨"B20200186105", "/eli/lta/2020/1861", "BEKH",
   "Bekendtgørelse om krydsoverensstemmelse for kalenderåret 2021", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 7, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "69", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 3", "§ 69", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200186105
