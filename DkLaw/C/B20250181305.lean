import DkLaw.Basic
import DkLaw.D.A20160115629
import DkLaw.D.A20230042429
import DkLaw.D.A20230076629
import DkLaw.D.A20260067529

namespace DkLaw.C.B20250181305
open DkLaw

def extRefs_A20160115629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20160115629", "8 a", 0⟩, ⟨"§ 2, stk. 1", "A20160115629", "2", 2⟩, ⟨"§ 6", "A20160115629", "26", 0⟩, ⟨"§ 9, stk. 1", "A20160115629", "7", 0⟩, ⟨"§ 14, stk. 2", "A20160115629", "19", 3⟩, ⟨"§ 15", "A20160115629", "19", 3⟩, ⟨"§ 16, stk. 1", "A20160115629", "19", 3⟩, ⟨"§ 16, stk. 2", "A20160115629", "19", 3⟩, ⟨"§ 19, stk. 1", "A20160115629", "19", 3⟩, ⟨"§ 19, stk. 2", "A20160115629", "19", 3⟩, ⟨"§ 26, stk. 1", "A20160115629", "12", 0⟩, ⟨"§ 26, stk. 3", "A20160115629", "12", 0⟩, ⟨"§ 27, stk. 1", "A20160115629", "12", 0⟩, ⟨"§ 30, stk. 1", "A20160115629", "21", 2⟩, ⟨"§ 30, stk. 2", "A20160115629", "26", 0⟩, ⟨"§ 32", "A20160115629", "26", 0⟩, ⟨"§ 45", "A20160115629", "47", 0⟩, ⟨"Indledning (hjemmel)", "A20160115629", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20160115629", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20160115629", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20160115629", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20160115629", "19", 5⟩, ⟨"Indledning (hjemmel)", "A20160115629", "21", 4⟩, ⟨"Indledning (hjemmel)", "A20160115629", "22 a", 4⟩, ⟨"Indledning (hjemmel)", "A20160115629", "27", 1⟩, ⟨"Indledning (hjemmel)", "A20160115629", "47 a", 0⟩]
def expectedExtFaults_A20160115629_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20160115629 § 8 a", "missing_para"⟩]
theorem ext_verified_A20160115629_0 : checkExtParaRefsTo DkLaw.D.A20160115629.law extRefs_A20160115629_0 = expectedExtFaults_A20160115629_0 := by decide +kernel

def extRefs_A20230042429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230042429", "21", 2⟩, ⟨"Indledning (hjemmel)", "A20230042429", "21", 3⟩]
def expectedExtFaults_A20230042429_0 : List ParaFault := []
theorem ext_verified_A20230042429_0 : checkExtParaRefsTo DkLaw.D.A20230042429.law extRefs_A20230042429_0 = expectedExtFaults_A20230042429_0 := by decide +kernel

def extRefs_A20230076629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230076629", "4", 0⟩]
def expectedExtFaults_A20230076629_0 : List ParaFault := []
theorem ext_verified_A20230076629_0 : checkExtParaRefsTo DkLaw.D.A20230076629.law extRefs_A20230076629_0 = expectedExtFaults_A20230076629_0 := by decide +kernel

def extRefs_A20260067529_0 : List ExtParaRef := [⟨"§ 42, stk. 2", "A20260067529", "19", 0⟩, ⟨"§ 44, stk. 1", "A20260067529", "19", 0⟩]
def expectedExtFaults_A20260067529_0 : List ParaFault := []
theorem ext_verified_A20260067529_0 : checkExtParaRefsTo DkLaw.D.A20260067529.law extRefs_A20260067529_0 = expectedExtFaults_A20260067529_0 := by decide +kernel

end DkLaw.C.B20250181305
