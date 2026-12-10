import DkLaw.Basic

namespace DkLaw.D.B20200051605
open DkLaw

def law : Law :=
  ⟨"B20200051605", "/eli/lta/2020/516", "BEKH",
   "Bekendtgørelse om bypass, nyttiggørelse og klapning af optaget havbundsmateriale", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 4", "20 b", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 11, stk. 1", "8", 1⟩, ⟨"§ 11, stk. 1", "8", 3⟩, ⟨"§ 11, stk. 1", "11", 3⟩, ⟨"§ 11, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 2", "8", 3⟩, ⟨"§ 11, stk. 2", "11", 3⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 18, stk. 1", "12", 0⟩, ⟨"§ 18, stk. 1", "13", 0⟩, ⟨"§ 20", "13", 1⟩, ⟨"§ 20", "13", 2⟩, ⟨"§ 20", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 4", "§ 20 b", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200051605
