import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229
import DkLaw.D.B20220101605

namespace DkLaw.C.B20150042905
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 5, stk. 4", "A20140043329", "24", 3⟩, ⟨"§ 5, stk. 4", "A20140043329", "24", 1⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250129829", "776", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "63", 0⟩, ⟨"§ 1, stk. 1", "A20260098229", "64", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "64", 0⟩, ⟨"§ 2, stk. 1", "A20260098229", "63", 0⟩, ⟨"§ 2, stk. 1", "A20260098229", "64", 0⟩, ⟨"§ 2, stk. 2", "A20260098229", "56", 1⟩, ⟨"§ 3", "A20260098229", "63", 1⟩, ⟨"§ 4, stk. 1", "A20260098229", "63", 3⟩, ⟨"§ 5, stk. 1", "A20260098229", "63", 0⟩, ⟨"§ 7", "A20260098229", "63", 9⟩, ⟨"§ 9, stk. 1", "A20260098229", "63", 8⟩, ⟨"§ 9, stk. 2", "A20260098229", "63", 8⟩, ⟨"§ 12, stk. 1", "A20260098229", "38", 0⟩, ⟨"§ 12, stk. 1", "A20260098229", "42", 0⟩, ⟨"§ 12, stk. 2", "A20260098229", "43", 3⟩, ⟨"§ 14, stk. 1", "A20260098229", "63", 5⟩, ⟨"§ 16, stk. 1", "A20260098229", "64", 1⟩, ⟨"§ 20, stk. 2", "A20260098229", "60", 0⟩, ⟨"§ 22, stk. 1", "A20260098229", "64", 1⟩, ⟨"§ 23, stk. 1", "A20260098229", "63", 1⟩, ⟨"§ 23, stk. 1", "A20260098229", "63", 2⟩, ⟨"§ 23, stk. 1", "A20260098229", "63", 3⟩, ⟨"§ 23, stk. 1", "A20260098229", "64", 1⟩, ⟨"Indledning (hjemmel)", "A20260098229", "63", 10⟩, ⟨"Indledning (hjemmel)", "A20260098229", "64", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "111", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

def extRefs_B20220101605_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "B20220101605", "20", 1⟩]
def expectedExtFaults_B20220101605_0 : List ParaFault := []
theorem ext_verified_B20220101605_0 : checkExtParaRefsTo DkLaw.D.B20220101605.law extRefs_B20220101605_0 = expectedExtFaults_B20220101605_0 := by decide +kernel

end DkLaw.C.B20150042905
