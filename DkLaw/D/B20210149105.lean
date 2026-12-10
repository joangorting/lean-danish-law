import DkLaw.Basic

namespace DkLaw.D.B20210149105
open DkLaw

def law : Law :=
  ⟨"B20210149105", "/eli/lta/2021/1491", "BEKH",
   "Bekendtgørelse om afgrænsning af anvendelsesområdet for lov om screening af visse udenlandske direkte investeringer m.v. i Danmark (investeringsscreeningsloven)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 2", "5", 1⟩, ⟨"§ 3, stk. 3", "12", 0⟩, ⟨"§ 3, stk. 3", "7", 0⟩, ⟨"§ 3, stk. 3", "8", 0⟩, ⟨"§ 3, stk. 3", "10", 0⟩, ⟨"§ 3, stk. 3", "11", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 1", "11", 0⟩, ⟨"§ 5, stk. 1", "17", 0⟩, ⟨"§ 6, stk. 1", "10", 0⟩, ⟨"§ 6, stk. 1", "11", 0⟩, ⟨"§ 6, stk. 2", "10", 0⟩, ⟨"§ 6, stk. 2", "11", 0⟩, ⟨"§ 6, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 3", "10", 0⟩, ⟨"§ 6, stk. 3", "11", 0⟩, ⟨"§ 6, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 7, stk. 1", "3", 2⟩, ⟨"§ 7, stk. 1", "3", 3⟩, ⟨"§ 8", "3", 1⟩, ⟨"§ 8", "3", 2⟩, ⟨"§ 8", "3", 3⟩, ⟨"§ 9", "3", 1⟩, ⟨"§ 9", "3", 2⟩, ⟨"§ 10, stk. 1", "3", 1⟩, ⟨"§ 10, stk. 1", "3", 2⟩, ⟨"§ 10, stk. 1", "3", 3⟩, ⟨"§ 11, stk. 1", "11", 3⟩, ⟨"§ 11, stk. 2", "1", 0⟩, ⟨"§ 11, stk. 2", "2", 0⟩, ⟨"§ 11, stk. 2", "3", 0⟩, ⟨"§ 11, stk. 2", "11", 3⟩, ⟨"§ 11, stk. 3", "3", 0⟩, ⟨"§ 11, stk. 3", "3", 3⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 1", "2", 1⟩, ⟨"§ 12, stk. 1", "2", 2⟩, ⟨"§ 12, stk. 1", "3", 1⟩, ⟨"§ 12, stk. 1", "3", 2⟩, ⟨"§ 12, stk. 1", "12", 3⟩, ⟨"§ 12, stk. 2", "7", 0⟩, ⟨"§ 12, stk. 2", "11", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 13, stk. 1", "1", 0⟩, ⟨"§ 13, stk. 1", "2", 1⟩, ⟨"§ 13, stk. 1", "2", 2⟩, ⟨"§ 13, stk. 1", "3", 1⟩, ⟨"§ 13, stk. 1", "3", 2⟩, ⟨"§ 13, stk. 1", "13", 3⟩, ⟨"§ 13, stk. 2", "7", 0⟩, ⟨"§ 13, stk. 2", "11", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "3", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 14, stk. 1", "1", 0⟩, ⟨"§ 14, stk. 1", "2", 1⟩, ⟨"§ 14, stk. 1", "2", 2⟩, ⟨"§ 14, stk. 1", "3", 1⟩, ⟨"§ 14, stk. 1", "3", 2⟩, ⟨"§ 14, stk. 1", "14", 3⟩, ⟨"§ 14, stk. 2", "7", 0⟩, ⟨"§ 14, stk. 2", "11", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "3", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16", "12", 0⟩, ⟨"§ 16", "14", 0⟩, ⟨"§ 17", "5", 1⟩, ⟨"§ 17", "12", 0⟩, ⟨"§ 17", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210149105
