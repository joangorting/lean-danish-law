import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20230071930
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229

namespace DkLaw.C.B20230090505
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 22", "A20140043329", "27", 6⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "53", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "54", 3⟩, ⟨"Indledning (hjemmel)", "A20230071930", "73", 4⟩, ⟨"Indledning (hjemmel)", "A20230071930", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "111", 3⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 21", "A20250129429", "152", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20250129829", "741", 0⟩, ⟨"§ 7, stk. 3", "A20250129829", "741", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1", "A20260098229", "51", 0⟩, ⟨"§ 1", "A20260098229", "53", 0⟩, ⟨"§ 1", "A20260098229", "54", 0⟩, ⟨"§ 5, stk. 1", "A20260098229", "53", 1⟩, ⟨"§ 5, stk. 2", "A20260098229", "53", 1⟩, ⟨"§ 5, stk. 3", "A20260098229", "53", 2⟩, ⟨"§ 5, stk. 3", "A20260098229", "51", 0⟩, ⟨"§ 7, stk. 4", "A20260098229", "73", 2⟩, ⟨"§ 15, stk. 1", "A20260098229", "54", 1⟩, ⟨"§ 16, stk. 1", "A20260098229", "54", 2⟩, ⟨"§ 17", "A20260098229", "24", 0⟩, ⟨"§ 24, stk. 1", "A20260098229", "51", 2⟩, ⟨"§ 24, stk. 1", "A20260098229", "54", 1⟩, ⟨"§ 24, stk. 1", "A20260098229", "54", 2⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20230090505
