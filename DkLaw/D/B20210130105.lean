import DkLaw.Basic

namespace DkLaw.D.B20210130105
open DkLaw

def law : Law :=
  ⟨"B20210130105", "/eli/lta/2021/1301", "BEKH",
   "Bekendtgørelse om pristillæg til elektricitet produceret ved afbrænding af biomasse i henhold til § 45 a i lov om fremme af vedvarende energi", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 6", "2", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 3⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 9, stk. 1", "45 a", 2⟩, ⟨"§ 9, stk. 1", "45 a", 3⟩, ⟨"§ 9, stk. 5", "5", 0⟩, ⟨"§ 10", "11", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "11", 0⟩, ⟨"§ 15, stk. 1", "6", 0⟩, ⟨"§ 15, stk. 1", "7", 0⟩, ⟨"§ 15, stk. 1", "9", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 17, stk. 1", "6", 0⟩, ⟨"§ 17, stk. 1", "9", 0⟩, ⟨"§ 17, stk. 3", "8", 0⟩, ⟨"§ 19, stk. 3", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9, stk. 1", "§ 45 a", "missing_para"⟩, ⟨"§ 9, stk. 1", "§ 45 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210130105
