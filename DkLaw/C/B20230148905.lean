import DkLaw.Basic
import DkLaw.D.A20250105429
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230148905
open DkLaw

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 28", "A20250105429", "3", 1⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 1", "A20260064229", "43", 1⟩, ⟨"§ 1", "A20260064229", "32", 1⟩, ⟨"§ 1", "A20260064229", "46", 1⟩, ⟨"§ 1", "A20260064229", "47", 1⟩, ⟨"§ 2", "A20260064229", "12", 3⟩, ⟨"§ 4, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 5, stk. 1", "A20260064229", "56", 1⟩, ⟨"§ 7, stk. 1", "A20260064229", "56", 2⟩, ⟨"§ 7, stk. 2", "A20260064229", "56", 2⟩, ⟨"§ 9, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 9, stk. 1", "A20260064229", "32", 1⟩, ⟨"§ 9, stk. 1", "A20260064229", "46", 1⟩, ⟨"§ 9, stk. 1", "A20260064229", "47", 1⟩, ⟨"§ 11, stk. 1", "A20260064229", "58", 2⟩, ⟨"§ 11, stk. 4", "A20260064229", "58", 2⟩, ⟨"§ 12, stk. 1", "A20260064229", "56", 1⟩, ⟨"§ 12, stk. 1", "A20260064229", "60", 1⟩, ⟨"§ 13, stk. 1", "A20260064229", "56", 2⟩, ⟨"§ 13, stk. 2", "A20260064229", "56", 2⟩, ⟨"§ 14, stk. 1", "A20260064229", "59", 1⟩, ⟨"§ 14, stk. 1", "A20260064229", "197", 0⟩, ⟨"§ 15", "A20260064229", "59", 1⟩, ⟨"§ 16, stk. 1", "A20260064229", "59", 1⟩, ⟨"Indledning (hjemmel)", "A20260064229", "56", 4⟩, ⟨"Indledning (hjemmel)", "A20260064229", "58", 5⟩, ⟨"Indledning (hjemmel)", "A20260064229", "59", 4⟩, ⟨"Indledning (hjemmel)", "A20260064229", "60", 2⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260068029", "9 a", 0⟩, ⟨"§ 6", "A20260068029", "9 a", 0⟩, ⟨"§ 10", "A20260068029", "9 a", 0⟩, ⟨"§ 11, stk. 4", "A20260068029", "9 a", 0⟩, ⟨"§ 12, stk. 1", "A20260068029", "9 a", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 24, stk. 2", "A20260097629", "15", 1⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230148905
