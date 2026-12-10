import DkLaw.Basic
import DkLaw.D.A20260020729
import DkLaw.D.A20260024229
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.B20250155905

namespace DkLaw.C.B20250156105
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260020729", "185 b", 3⟩, ⟨"§ 1, stk. 1", "A20260020729", "105", 2⟩, ⟨"§ 3, stk. 2", "A20260020729", "185 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260020729", "185 b", 5⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260024229_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260024229", "9", 0⟩, ⟨"§ 6", "A20260024229", "2", 0⟩]
def expectedExtFaults_A20260024229_0 : List ParaFault := []
theorem ext_verified_A20260024229_0 : checkExtParaRefsTo DkLaw.D.A20260024229.law extRefs_A20260024229_0 = expectedExtFaults_A20260024229_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "6", 1⟩, ⟨"§ 1, stk. 1", "A20260064129", "101", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "101 a", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "103", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "104", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "107", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "110", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "5", 3⟩, ⟨"§ 3, stk. 2", "A20260064129", "5", 0⟩, ⟨"§ 3, stk. 3", "A20260064129", "13 b", 2⟩, ⟨"§ 4", "A20260064129", "107", 0⟩, ⟨"§ 4", "A20260064129", "110", 0⟩, ⟨"§ 4", "A20260064129", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20260064129", "6", 3⟩, ⟨"Indledning (hjemmel)", "A20260064129", "108", 5⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064229", "173", 1⟩, ⟨"§ 1, stk. 1", "A20260064229", "43", 3⟩, ⟨"§ 1, stk. 1", "A20260064229", "83", 0⟩, ⟨"§ 1, stk. 1", "A20260064229", "84", 0⟩, ⟨"§ 1, stk. 1", "A20260064229", "33", 0⟩, ⟨"§ 1, stk. 2", "A20260064229", "13", 3⟩, ⟨"§ 3, stk. 2", "A20260064229", "13", 0⟩, ⟨"§ 3, stk. 3", "A20260064229", "161", 1⟩, ⟨"§ 5, stk. 1", "A20260064229", "174", 0⟩, ⟨"§ 5, stk. 1", "A20260064229", "179", 0⟩, ⟨"§ 6", "A20260064229", "124", 0⟩, ⟨"Indledning (hjemmel)", "A20260064229", "173", 3⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_B20250155905_0 : List ExtParaRef := [⟨"§ 6", "B20250155905", "1", 0⟩]
def expectedExtFaults_B20250155905_0 : List ParaFault := []
theorem ext_verified_B20250155905_0 : checkExtParaRefsTo DkLaw.D.B20250155905.law extRefs_B20250155905_0 = expectedExtFaults_B20250155905_0 := by decide +kernel

end DkLaw.C.B20250156105
