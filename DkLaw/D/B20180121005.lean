import DkLaw.Basic

namespace DkLaw.D.B20180121005
open DkLaw

def law : Law :=
  ⟨"B20180121005", "/eli/lta/2018/1210", "BEKH",
   "Bekendtgørelse om optjening af ret til ydelser efter lov om børnetilskud og forskudsvis udbetaling af børnebidrag", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 13, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 1", "3", 3⟩, ⟨"§ 3, stk. 1", "3", 4⟩, ⟨"§ 3, stk. 1", "3", 5⟩, ⟨"§ 3, stk. 1", "3", 6⟩, ⟨"§ 3, stk. 1", "3", 7⟩, ⟨"§ 3, stk. 1", "3", 8⟩, ⟨"§ 3, stk. 1", "3", 9⟩, ⟨"§ 3, stk. 1", "3", 10⟩, ⟨"§ 3, stk. 1", "3", 11⟩, ⟨"§ 3, stk. 1", "3", 12⟩, ⟨"§ 3, stk. 13", "3", 1⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 4", "8", 0⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "8", 0⟩, ⟨"§ 7", "14", 0⟩, ⟨"§ 8", "2", 0⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 8", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7", "§ 14", "missing_para"⟩, ⟨"§ 8", "§ 15", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180121005
