import DkLaw.Basic

namespace DkLaw.D.B20190130505
open DkLaw

def law : Law :=
  ⟨"B20190130505", "/eli/lta/2019/1305", "BEKH",
   "Bekendtgørelse om kvalifikationskrav til kokke uden dansk sønæringsbevis som skibskok til at gøre tjeneste som skibskok i handelsskibe registreret i Dansk Internationalt Skibsregister", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "8", 0⟩, ⟨"§ 2, stk. 2", "4", 0⟩, ⟨"§ 2, stk. 2", "4", 2⟩, ⟨"§ 3, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "2", 2⟩, ⟨"§ 5, stk. 1", "8", 2⟩, ⟨"§ 5, stk. 2", "8", 2⟩, ⟨"§ 8, stk. 3", "2", 0⟩, ⟨"§ 8, stk. 3", "5", 0⟩, ⟨"§ 8, stk. 3", "7", 0⟩, ⟨"§ 8, stk. 3", "14", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9", "2", 2⟩, ⟨"§ 10, stk. 1", "10", 0⟩, ⟨"§ 10, stk. 4", "2", 2⟩, ⟨"§ 12", "3", 2⟩, ⟨"§ 12", "4", 2⟩, ⟨"§ 12", "2", 0⟩, ⟨"§ 13, stk. 1", "2", 1⟩, ⟨"§ 13, stk. 1", "2", 2⟩, ⟨"§ 13, stk. 1", "8", 1⟩, ⟨"§ 13, stk. 1", "9", 0⟩, ⟨"§ 13, stk. 1", "10", 3⟩, ⟨"§ 13, stk. 2", "8", 1⟩, ⟨"§ 13, stk. 2", "8", 2⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "2", 2⟩, ⟨"§ 14, stk. 3", "10", 0⟩, ⟨"§ 14, stk. 4", "4", 2⟩, ⟨"§ 15, stk. 3", "15", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190130505
