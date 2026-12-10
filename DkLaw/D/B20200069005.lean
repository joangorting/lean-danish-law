import DkLaw.Basic

namespace DkLaw.D.B20200069005
open DkLaw

def law : Law :=
  ⟨"B20200069005", "/eli/lta/2020/690", "BEKH",
   "Bekendtgørelse om anmeldelse af fusioner", "",
   (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "12 a", 1⟩, ⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 2", "2", 2⟩, ⟨"§ 4, stk. 2", "2", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 2", "§ 12 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200069005
