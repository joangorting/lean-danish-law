import DkLaw.Basic

namespace DkLaw.D.B20200069505
open DkLaw

def law : Law :=
  ⟨"B20200069505", "/eli/lta/2020/695", "BEKH",
   "Bekendtgørelse om pulje til fremme af cykelparkering i kombination med kollektiv trafik", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 8, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 1⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 8", "11", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 6", "4", 2⟩, ⟨"§ 9, stk. 6", "9", 4⟩, ⟨"§ 9, stk. 7", "10", 0⟩, ⟨"§ 9, stk. 7", "9", 8⟩, ⟨"§ 9, stk. 8", "10", 2⟩, ⟨"§ 9, stk. 8", "9", 7⟩, ⟨"§ 10", "9", 8⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9, stk. 8", "§ 10, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200069505
