import DkLaw.Basic

namespace DkLaw.D.B20220013005
open DkLaw

def law : Law :=
  ⟨"B20220013005", "/eli/lta/2022/130", "BEKH",
   "Bekendtgørelse om reklame m.v. for lægemidler til dyr", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 7", "6", 2⟩, ⟨"§ 8, stk. 1", "12", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 12", "3", 0⟩, ⟨"§ 12", "8", 0⟩, ⟨"§ 12", "13", 0⟩, ⟨"§ 12", "14", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 1", "15", 0⟩, ⟨"§ 19, stk. 1", "16", 0⟩, ⟨"§ 19, stk. 2", "15", 0⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 21, stk. 1", "15", 0⟩, ⟨"§ 22, stk. 1", "2", 2⟩, ⟨"§ 22, stk. 1", "2", 3⟩, ⟨"§ 22, stk. 1", "3", 2⟩, ⟨"§ 22, stk. 1", "3", 3⟩, ⟨"§ 22, stk. 1", "4", 0⟩, ⟨"§ 22, stk. 1", "6", 1⟩, ⟨"§ 22, stk. 1", "6", 2⟩, ⟨"§ 22, stk. 1", "7", 0⟩, ⟨"§ 22, stk. 1", "8", 0⟩, ⟨"§ 22, stk. 1", "9", 2⟩, ⟨"§ 22, stk. 1", "10", 1⟩, ⟨"§ 22, stk. 1", "11", 0⟩, ⟨"§ 22, stk. 1", "13", 0⟩, ⟨"§ 22, stk. 1", "21", 0⟩, ⟨"§ 22, stk. 1", "3", 1⟩, ⟨"§ 22, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220013005
