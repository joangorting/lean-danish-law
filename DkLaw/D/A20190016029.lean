import DkLaw.Basic

namespace DkLaw.D.A20190016029
open DkLaw

def law : Law :=
  ⟨"A20190016029", "/eli/lta/2019/160", "LBKH",
   "Bekendtgørelse af lov om administration af tilskud fra Den Europæiske Regionalfond og Den Europæiske Socialfond", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"repealed", 0, []⟩ .leaf)) "12" ⟨"repealed", 0, []⟩ (.node (.node .leaf "12 a" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 8, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf)) "6 a" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6 b" ⟨"active", 2, []⟩ .leaf) "6 c" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 6 b, stk. 1", "6 a", 1⟩, ⟨"§ 6 b, stk. 1", "6 a", 4⟩, ⟨"§ 6 b, stk. 2", "6 a", 1⟩, ⟨"§ 6 b, stk. 2", "6 a", 4⟩, ⟨"§ 6 c, stk. 1", "6 a", 1⟩, ⟨"§ 6 c, stk. 1", "6 a", 4⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 16, stk. 4", "16", 2⟩, ⟨"§ 16, stk. 4", "16", 3⟩, ⟨"§ 16, stk. 6", "16", 2⟩, ⟨"§ 16, stk. 6", "16", 3⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 19, stk. 4", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190016029
