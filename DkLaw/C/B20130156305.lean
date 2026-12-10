import DkLaw.Basic
import DkLaw.D.A20190006329
import DkLaw.D.A20200012129
import DkLaw.D.A20230101029
import DkLaw.D.A20240046029
import DkLaw.D.A20250060329
import DkLaw.D.A20250103829
import DkLaw.D.A20250105429
import DkLaw.D.A20260064129
import DkLaw.D.A20260095329

namespace DkLaw.C.B20130156305
open DkLaw

def extRefs_A20190006329_0 : List ExtParaRef := [⟨"§ 10", "A20190006329", "4", 2⟩]
def expectedExtFaults_A20190006329_0 : List ParaFault := []
theorem ext_verified_A20190006329_0 : checkExtParaRefsTo DkLaw.D.A20190006329.law extRefs_A20190006329_0 = expectedExtFaults_A20190006329_0 := by decide +kernel

def extRefs_A20200012129_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20200012129", "2", 0⟩, ⟨"§ 5, stk. 3", "A20200012129", "2", 0⟩]
def expectedExtFaults_A20200012129_0 : List ParaFault := []
theorem ext_verified_A20200012129_0 : checkExtParaRefsTo DkLaw.D.A20200012129.law extRefs_A20200012129_0 = expectedExtFaults_A20200012129_0 := by decide +kernel

def extRefs_A20230101029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230101029", "6", 5⟩, ⟨"§ 14, stk. 1", "A20230101029", "6", 5⟩]
def expectedExtFaults_A20230101029_0 : List ParaFault := []
theorem ext_verified_A20230101029_0 : checkExtParaRefsTo DkLaw.D.A20230101029.law extRefs_A20230101029_0 = expectedExtFaults_A20230101029_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20240046029", "43", 1⟩, ⟨"§ 2, stk. 4", "A20240046029", "43", 2⟩, ⟨"§ 2, stk. 4", "A20240046029", "44", 0⟩, ⟨"§ 3", "A20240046029", "43", 1⟩, ⟨"§ 3", "A20240046029", "43", 2⟩, ⟨"§ 4, stk. 3", "A20240046029", "43", 1⟩, ⟨"§ 4, stk. 3", "A20240046029", "43", 2⟩, ⟨"§ 4, stk. 3", "A20240046029", "44", 0⟩, ⟨"§ 4, stk. 3", "A20240046029", "2", 4⟩, ⟨"§ 5, stk. 3", "A20240046029", "43", 1⟩, ⟨"§ 5, stk. 3", "A20240046029", "43", 2⟩, ⟨"§ 5, stk. 3", "A20240046029", "44", 0⟩, ⟨"§ 5, stk. 3", "A20240046029", "2", 4⟩, ⟨"§ 6, stk. 1", "A20240046029", "48 e", 0⟩, ⟨"§ 6, stk. 1", "A20240046029", "48 f", 0⟩, ⟨"§ 6, stk. 1", "A20240046029", "3", 0⟩, ⟨"§ 6, stk. 1", "A20240046029", "4", 0⟩, ⟨"§ 6, stk. 2", "A20240046029", "48 e", 0⟩, ⟨"§ 6, stk. 3", "A20240046029", "48 e", 0⟩, ⟨"§ 7, stk. 3", "A20240046029", "25 a", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20250060329_0 : List ExtParaRef := [⟨"§ 8", "A20250060329", "2", 1⟩, ⟨"§ 9", "A20250060329", "4", 5⟩, ⟨"§ 9", "A20250060329", "2", 1⟩, ⟨"§ 10", "A20250060329", "2", 1⟩, ⟨"§ 11", "A20250060329", "2", 1⟩, ⟨"§ 12", "A20250060329", "2", 1⟩, ⟨"§ 12", "A20250060329", "2", 3⟩, ⟨"§ 15, stk. 3", "A20250060329", "5", 5⟩, ⟨"§ 15, stk. 3", "A20250060329", "11", 2⟩, ⟨"§ 16", "A20250060329", "2", 1⟩, ⟨"§ 17", "A20250060329", "2", 1⟩, ⟨"§ 17", "A20250060329", "2", 2⟩, ⟨"§ 18", "A20250060329", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20250060329", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20250060329", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20250060329", "13", 0⟩]
def expectedExtFaults_A20250060329_0 : List ParaFault := []
theorem ext_verified_A20250060329_0 : checkExtParaRefsTo DkLaw.D.A20250060329.law extRefs_A20250060329_0 = expectedExtFaults_A20250060329_0 := by decide +kernel

def extRefs_A20250103829_0 : List ExtParaRef := [⟨"§ 27, stk. 1", "A20250103829", "19", 0⟩, ⟨"§ 27, stk. 1", "A20250103829", "52", 0⟩]
def expectedExtFaults_A20250103829_0 : List ParaFault := []
theorem ext_verified_A20250103829_0 : checkExtParaRefsTo DkLaw.D.A20250103829.law extRefs_A20250103829_0 = expectedExtFaults_A20250103829_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20250105429", "3", 1⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 9", "A20260064129", "78", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 9", "A20260064129 § 78", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 12", "A20260095329", "7", 0⟩, ⟨"§ 12", "A20260095329", "8", 0⟩, ⟨"§ 12", "A20260095329", "9 b", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20130156305
