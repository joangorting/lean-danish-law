import DkLaw.Basic

namespace DkLaw.D.B20140111605
open DkLaw

def law : Law :=
  ⟨"B20140111605", "/eli/lta/2014/1116", "BEKH",
   "Bekendtgørelse om kurser og beviser til sygdomsbehandlere i skibe (de maritime sygdomsbehandlerkurser)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 6, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 2", "11", 0⟩, ⟨"§ 4, stk. 3", "11", 5⟩, ⟨"§ 4, stk. 4", "8", 0⟩, ⟨"§ 4, stk. 4", "11", 1⟩, ⟨"§ 4, stk. 4", "11", 2⟩, ⟨"§ 4, stk. 4", "11", 3⟩, ⟨"§ 4, stk. 4", "11", 5⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 2", "4", 3⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 5", "4", 3⟩, ⟨"§ 12, stk. 1", "3", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "3", 3⟩, ⟨"§ 13, stk. 1", "12", 2⟩, ⟨"§ 13, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 2", "12", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 13, stk. 1", "§ 3, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140111605
