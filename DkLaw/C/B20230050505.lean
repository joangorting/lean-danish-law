import DkLaw.Basic
import DkLaw.D.A20230049429
import DkLaw.D.A20260036629
import DkLaw.D.A20260038729
import DkLaw.D.A20260062429

namespace DkLaw.C.B20230050505
open DkLaw

def extRefs_A20230049429_0 : List ExtParaRef := [⟨"§ 22, stk. 1", "A20230049429", "1", 0⟩, ⟨"§ 22, stk. 1", "A20230049429", "8", 0⟩, ⟨"§ 22, stk. 2", "A20230049429", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20230049429", "12", 6⟩]
def expectedExtFaults_A20230049429_0 : List ParaFault := []
theorem ext_verified_A20230049429_0 : checkExtParaRefsTo DkLaw.D.A20230049429.law extRefs_A20230049429_0 = expectedExtFaults_A20230049429_0 := by decide +kernel

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"§ 1", "A20260036629", "30", 1⟩, ⟨"§ 1", "A20260036629", "33", 0⟩, ⟨"§ 1", "A20260036629", "34", 0⟩, ⟨"§ 1", "A20260036629", "34 a", 0⟩, ⟨"§ 1", "A20260036629", "30", 8⟩, ⟨"§ 1", "A20260036629", "30", 13⟩, ⟨"§ 5, stk. 2", "A20260036629", "33", 0⟩, ⟨"§ 7, stk. 1", "A20260036629", "30 b", 1⟩, ⟨"§ 7, stk. 1", "A20260036629", "30 b", 2⟩, ⟨"§ 7, stk. 4", "A20260036629", "33 b", 0⟩, ⟨"§ 10, stk. 1", "A20260036629", "30 b", 1⟩, ⟨"§ 10, stk. 1", "A20260036629", "30 b", 2⟩, ⟨"§ 11", "A20260036629", "30 b", 1⟩, ⟨"§ 11", "A20260036629", "30 b", 2⟩, ⟨"§ 11", "A20260036629", "11 j", 0⟩, ⟨"§ 11", "A20260036629", "11 k", 0⟩, ⟨"§ 12, stk. 1", "A20260036629", "30 b", 1⟩, ⟨"§ 12, stk. 1", "A20260036629", "30 b", 2⟩, ⟨"§ 12, stk. 1", "A20260036629", "12", 0⟩, ⟨"§ 13, stk. 1", "A20260036629", "30 b", 1⟩, ⟨"§ 13, stk. 1", "A20260036629", "30 b", 2⟩, ⟨"§ 14", "A20260036629", "30 b", 1⟩, ⟨"§ 14", "A20260036629", "30 b", 2⟩, ⟨"§ 21", "A20260036629", "17", 2⟩, ⟨"§ 21", "A20260036629", "43", 1⟩, ⟨"Indledning (hjemmel)", "A20260036629", "17", 2⟩, ⟨"Indledning (hjemmel)", "A20260036629", "30", 8⟩, ⟨"Indledning (hjemmel)", "A20260036629", "30", 11⟩, ⟨"Indledning (hjemmel)", "A20260036629", "30 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260036629", "33", 0⟩, ⟨"Indledning (hjemmel)", "A20260036629", "33 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260036629", "34 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260036629", "39", 0⟩, ⟨"Indledning (hjemmel)", "A20260036629", "43", 1⟩, ⟨"Indledning (hjemmel)", "A20260036629", "54", 1⟩, ⟨"Indledning (hjemmel)", "A20260036629", "54", 2⟩, ⟨"Indledning (hjemmel)", "A20260036629", "54", 4⟩, ⟨"Indledning (hjemmel)", "A20260036629", "58", 7⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260038729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038729", "10 g", 0⟩]
def expectedExtFaults_A20260038729_0 : List ParaFault := []
theorem ext_verified_A20260038729_0 : checkExtParaRefsTo DkLaw.D.A20260038729.law extRefs_A20260038729_0 = expectedExtFaults_A20260038729_0 := by decide +kernel

def extRefs_A20260062429_0 : List ExtParaRef := [⟨"§ 7, stk. 4", "A20260062429", "61", 2⟩, ⟨"§ 7, stk. 4", "A20260062429", "62", 2⟩, ⟨"§ 7, stk. 4", "A20260062429", "63", 0⟩, ⟨"§ 7, stk. 4", "A20260062429", "69", 1⟩, ⟨"§ 13, stk. 1", "A20260062429", "13", 0⟩, ⟨"§ 14", "A20260062429", "61", 2⟩, ⟨"§ 14", "A20260062429", "62", 2⟩, ⟨"§ 14", "A20260062429", "63", 0⟩]
def expectedExtFaults_A20260062429_0 : List ParaFault := []
theorem ext_verified_A20260062429_0 : checkExtParaRefsTo DkLaw.D.A20260062429.law extRefs_A20260062429_0 = expectedExtFaults_A20260062429_0 := by decide +kernel

end DkLaw.C.B20230050505
