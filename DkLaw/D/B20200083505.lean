import DkLaw.Basic

namespace DkLaw.D.B20200083505
open DkLaw

def law : Law :=
  ⟨"B20200083505", "/eli/lta/2020/835", "BEKH",
   "Bekendtgørelse om udmøntning af kapitel 2 a i lov nr. 326 af 31. marts 2020 og lov nr. 612 af 14. maj 2020 om udvidet dækningsområde for Rejsegarantifonden som følge af COVID-19", "",
   (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "7 a", 1⟩, ⟨"§ 1, stk. 2", "7 a", 2⟩, ⟨"§ 1, stk. 2", "7 d", 1⟩, ⟨"§ 1, stk. 3", "7 a", 1⟩, ⟨"§ 1, stk. 3", "7 a", 2⟩, ⟨"§ 1, stk. 5", "7 d", 1⟩, ⟨"§ 1, stk. 7", "1", 2⟩, ⟨"§ 1, stk. 7", "1", 3⟩, ⟨"§ 1, stk. 7", "1", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 2", "§ 7 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 7 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 7 d", "missing_para"⟩, ⟨"§ 1, stk. 3", "§ 7 a", "missing_para"⟩, ⟨"§ 1, stk. 3", "§ 7 a", "missing_para"⟩, ⟨"§ 1, stk. 5", "§ 7 d", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200083505
